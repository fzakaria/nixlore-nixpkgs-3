From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chrome-export: init at 2.0.2
Date: Wed, 19 Jun 2019 12:35:47 +0000
Message-ID: <63371.r251667024@nixpkgs.nixlore.dev>
In-Reply-To: <63371@nixpkgs.nixlore.dev>
References: <63371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63371#pullrequestreview-251667024
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

This should rather be packaged using `mkPythonApplication` rather than `mkDerivation`, I guess...
