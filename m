From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] starship: init at 0.10.1
Date: Fri, 16 Aug 2019 22:07:54 +0000
Message-ID: <66730.r276185774@nixpkgs.nixlore.dev>
In-Reply-To: <66730@nixpkgs.nixlore.dev>
References: <66730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66730#pullrequestreview-276185774
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

since the package is being called from all-packages, just pass the package names in question. Also makes overriding a lot easier.
