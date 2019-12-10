From: "etu" <etu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: PHP 7.4 zip extension missing
Date: Tue, 10 Dec 2019 16:53:37 +0000
Message-ID: <75427.c564127038@nixpkgs.nixlore.dev>
In-Reply-To: <75427@nixpkgs.nixlore.dev>
References: <75427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/75427#issuecomment-564127038
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@pbogdan So the docs is not updated yet, oh well. I've checked the configure script and have made a PR just now (#75444) to address this :slightly_smiling_face: 

They seem to rely on pkg-config to find the libzip nowadays. Which is good.
