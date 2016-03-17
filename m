From: "puffnfresh" <puffnfresh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hipchat: 2.2.1388 -> 4.0.1631
Date: Thu, 17 Mar 2016 23:51:24 +0000
Message-ID: <13989.c198135774@nixpkgs.nixlore.dev>
In-Reply-To: <13989@nixpkgs.nixlore.dev>
References: <13989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13989#issuecomment-198135774
X-GitHub-Login: puffnfresh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@joachifm I'm not sure why, but it seems your /usr/lib is being picked up and it has a different QT version. It's possible that it would work with the last version (by coincidentally sharing the same version of QT) but also possible that it wouldn't, since I don't think I changed anything around that.

@copumpkin yes, we should have all Atlassian software packaged!
