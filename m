From: "ssgen" <ssgen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Plasma 5.11.1 shows black screen after login through sddm
Date: Fri, 27 Oct 2017 07:20:48 +0000
Message-ID: <30789.c339893583@nixpkgs.nixlore.dev>
In-Reply-To: <30789@nixpkgs.nixlore.dev>
References: <30789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30789#issuecomment-339893583
X-GitHub-Login: ssgen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Had the same problem - solved by deleting /var/lib/sddm/.cache as suggested by:
https://bbs.archlinux.org/viewtopic.php?id=222486
Regards
