From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cloud-custodian: init at 0.8.45.1
Date: Thu, 31 Oct 2019 07:46:43 +0000
Message-ID: <72325.r309692313@nixpkgs.nixlore.dev>
In-Reply-To: <72325@nixpkgs.nixlore.dev>
References: <72325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72325#pullrequestreview-309692313
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

if you're going to remain an application outside of python-modules, then you should pass in the python interpreter to the expression and use `python.pkgs` to access the packages
