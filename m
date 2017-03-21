From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: enabling texture floats in Mesa
Date: Tue, 21 Mar 2017 12:39:56 +0000
Message-ID: <24116.c288066069@nixpkgs.nixlore.dev>
In-Reply-To: <24116@nixpkgs.nixlore.dev>
References: <24116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24116#issuecomment-288066069
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@abbradar 
`enableTextureFloats = head (splitString "/" config.time.timeZone) != "America";` ?
;)
