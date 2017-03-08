From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Overriding python wrapper paths is painful/impossible
Date: Wed, 08 Mar 2017 14:40:26 +0000
Message-ID: <23639.c285058134@nixpkgs.nixlore.dev>
In-Reply-To: <23639@nixpkgs.nixlore.dev>
References: <23639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23639#issuecomment-285058134
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, probably makes sense. My main issue with undoing the wrapping myself is that I don't know how to replicate the default wrapping behavior myself, at a later time.

Part of it might be that `wrapPythonPrograms` is rather magical. I'll poke around and see if I can figure it out.

Edit: I think I have a cuter solution, will PR soon
