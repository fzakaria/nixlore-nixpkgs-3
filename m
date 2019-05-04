From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Gimp plugin "resynthesizer2" is not actually installed
Date: Sat, 04 May 2019 01:52:41 +0000
Message-ID: <60834.c489284420@nixpkgs.nixlore.dev>
In-Reply-To: <60834@nixpkgs.nixlore.dev>
References: <60834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/60834#issuecomment-489284420
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, there was an issue with `makeFlags`, `placeholder` saves us.
