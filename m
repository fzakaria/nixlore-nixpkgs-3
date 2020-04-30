From: "danielfullmer" <danielfullmer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd-boot: default boot entry ignored with systemd v245
Date: Thu, 30 Apr 2020 22:10:43 +0000
Message-ID: <86422.c622142978@nixpkgs.nixlore.dev>
In-Reply-To: <86422@nixpkgs.nixlore.dev>
References: <86422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86422#issuecomment-622142978
X-GitHub-Login: danielfullmer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, it does. But my concern is that it would break this for people who hadn't already run `bootctl update`.
