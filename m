From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: "Inappropriate ioctl for device while reading flags on /var/empty" when /var/empty is on tmpfs
Date: Tue, 20 Sep 2016 15:38:30 +0000
Message-ID: <18781.c248340140@nixpkgs.nixlore.dev>
In-Reply-To: <18781@nixpkgs.nixlore.dev>
References: <18781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18781#issuecomment-248340140
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

chattr 2>/dev/null || true please :smile:
