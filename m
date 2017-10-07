From: "bachp" <bachp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] glusterfs: Glusterfs 3.12 and service cherry-picks
Date: Sat, 07 Oct 2017 16:33:39 +0000
Message-ID: <29952.c334947810@nixpkgs.nixlore.dev>
In-Reply-To: <29952@nixpkgs.nixlore.dev>
References: <29952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29952#issuecomment-334947810
X-GitHub-Login: bachp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think my usage of gluster is a lot simpler than @nh2. I currently don't use any declarative configuration of gluster volumes but mainly depend on the service to have the gluster daemons running.
I think @nh2 you did a very good job so far improving gluster support in NixOS. I would also like to see a test for glusterfs that is based on the nixops setup mentioned above.
