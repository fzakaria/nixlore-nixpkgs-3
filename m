From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Document Postgresql upgrade
Date: Sun, 28 Feb 2016 17:10:50 +0000
Message-ID: <7454.c189909017@nixpkgs.nixlore.dev>
In-Reply-To: <7454@nixpkgs.nixlore.dev>
References: <7454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7454#issuecomment-189909017
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Shouldn't we switch the default user to "postgres" on new databases and keep the "root" account around for existing-ones ?  See 0506f0a70d5fbf4226b828d5344f2f0fa2079411
