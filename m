From: "ambrop72" <ambrop72@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: KDE4 libraries duplication/inconsistency
Date: Sat, 21 Mar 2015 19:34:12 +0000
Message-ID: <6883.c84434777@nixpkgs.nixlore.dev>
In-Reply-To: <6883@nixpkgs.nixlore.dev>
References: <6883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6883#issuecomment-84434777
X-GitHub-Login: ambrop72
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, I mean, I would do it by removing _just_ kdelibs from kdeApps and patch it in kde4, as in my pull request. It seems safer to me, than removing kdelibs from kde4 and making it rely on kdeApps.kdelibs. But I don't have a strong opinion on this if it works in the end.
