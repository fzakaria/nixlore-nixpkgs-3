From: "smaret" <smaret@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mkl: incorrect install_name on Darwin
Date: Wed, 20 Mar 2019 09:38:00 +0000
Message-ID: <57697.c474755424@nixpkgs.nixlore.dev>
In-Reply-To: <57697@nixpkgs.nixlore.dev>
References: <57697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/57697#issuecomment-474755424
X-GitHub-Login: smaret
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I didn't know about `fixDarwinDylibNames`, thanks for pointing it to me. It does not seem to work in `stdenvNoCC` that `mkl` is using. Is it intended, or is it a bug?
