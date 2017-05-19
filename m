From: "juselius" <juselius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: SSH connection to systemd container freezes
Date: Fri, 19 May 2017 08:15:42 +0000
Message-ID: <25882.c302639625@nixpkgs.nixlore.dev>
In-Reply-To: <25882@nixpkgs.nixlore.dev>
References: <25882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25882#issuecomment-302639625
X-GitHub-Login: juselius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There was no sshd running in the container, and I could not restart the service either. I have no idea what might have happened, but when I create a new container it works perfectly! Something must have gotten corrupted somehow, but how is beyond me. The only real difference between the two containers is that the misbehaving one was created using a slightly older version of NixOS.
