From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nvidia GTX 980 "(EE) No devices detected"
Date: Fri, 27 Dec 2019 14:26:03 +0000
Message-ID: <76569.c569280424@nixpkgs.nixlore.dev>
In-Reply-To: <76569@nixpkgs.nixlore.dev>
References: <76569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/76569#issuecomment-569280424
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That must be some older master, as the log shows driver version 435.21 and on master I see 440.44, but both version explicitly list your card as supported, so I don't expect upgrading will help by itself.
