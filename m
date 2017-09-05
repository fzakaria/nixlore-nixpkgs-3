From: "vyp" <vyp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tigervnc references /usr/bin/ssh for launching tunnel
Date: Tue, 05 Sep 2017 01:02:20 +0000
Message-ID: <29003.c327045599@nixpkgs.nixlore.dev>
In-Reply-To: <29003@nixpkgs.nixlore.dev>
References: <29003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29003#issuecomment-327045599
X-GitHub-Login: vyp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see, where is that documented?

The reason I asked that is because it seemed like `/usr/bin/ssh` was set as a default parameter value [here](https://github.com/TigerVNC/tigervnc/blob/82e753d4e1928342c82cc7b82e854aa2666d1145/java/com/tigervnc/vncviewer/Parameters.java#L232), so I thought this could just be patched in nixpkgs.
