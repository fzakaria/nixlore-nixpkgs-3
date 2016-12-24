From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: /etc/hosts missing localhost 15.09.1012.9fe0c23 (Dingo)
Date: Sat, 24 Dec 2016 22:27:58 +0000
Message-ID: <12928.c269102699@nixpkgs.nixlore.dev>
In-Reply-To: <12928@nixpkgs.nixlore.dev>
References: <12928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12928#issuecomment-269102699
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nss_myhostname was not correctly module before: 
this is fixed in unstable: https://github.com/NixOS/nixpkgs/commit/987aac77945e2bee070723c9758f8173e9e7e974
