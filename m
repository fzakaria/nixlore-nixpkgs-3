From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sddm-kcm: init at 5.10.5
Date: Thu, 12 Oct 2017 20:14:08 +0000
Message-ID: <30354.c336252737@nixpkgs.nixlore.dev>
In-Reply-To: <30354@nixpkgs.nixlore.dev>
References: <30354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30354#issuecomment-336252737
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> as it tries to change /etc/sddm.conf which is obviously read-only.

Its not implemented in such a way that it detects its read-only and just greys out all options?
