From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pythonPackages.limnoria: Add optional dependencies and enable tests
Date: Mon, 13 Apr 2020 01:12:22 +0000
Message-ID: <84989.r391913395@nixpkgs.nixlore.dev>
In-Reply-To: <84989@nixpkgs.nixlore.dev>
References: <84989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84989#pullrequestreview-391913395
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

generally optional dependencies are avoided as then even packages that just need the base functionality now have to pull the entire optional dependency tree.

if you just want the tests to be ran, then only include them in checkInputs.
