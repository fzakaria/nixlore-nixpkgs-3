From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Weird DNS resolutions with NixOS + NetworkManager
Date: Fri, 07 Dec 2018 09:50:53 +0000
Message-ID: <50290.c445179683@nixpkgs.nixlore.dev>
In-Reply-To: <50290@nixpkgs.nixlore.dev>
References: <50290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/50290#issuecomment-445179683
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Related: the DNS community is now pushing harder for EDNS compliance: https://dnsflagday.net/  (it was standardized some 19 years ago)  though that's more relevant to authoritative servers whereas OSs/browsers are directly interacting with resolvers.  It is relevant to all those "middle-boxes" blindly blocking packets that contain EDNS.
