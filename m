From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pinnwand: init at 1.1.0
Date: Wed, 27 May 2020 05:36:27 +0000
Message-ID: <88995.c634439299@nixpkgs.nixlore.dev>
In-Reply-To: <88995@nixpkgs.nixlore.dev>
References: <88995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88995#issuecomment-634439299
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

is this the only package which needs tornado 6? I would prefer to remove pinning from python_modules, as it can make incoherent environments.

please move the pinning into the application expressions, aws-cli is an example of how to do this.

edit. I glanced over this in the first review, sorry
