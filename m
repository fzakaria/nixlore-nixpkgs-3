From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix filename for udev network interface rules
Date: Fri, 05 Dec 2014 16:00:14 +0000
Message-ID: <5235.c65809771@nixpkgs.nixlore.dev>
In-Reply-To: <5235@nixpkgs.nixlore.dev>
References: <5235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5235#issuecomment-65809771
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Btw I just disabled `networking.usePredictableInterfaceNames` without applying this patch, and I get unpredictable names. Perhaps that filename is deprecated but still works?

Edit: still testing it better, a little confused.
