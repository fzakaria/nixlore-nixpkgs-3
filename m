From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] container: Increase startup timeout
Date: Tue, 06 Sep 2016 23:17:08 +0000
Message-ID: <18377.c245125764@nixpkgs.nixlore.dev>
In-Reply-To: <18377@nixpkgs.nixlore.dev>
References: <18377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18377#issuecomment-245125764
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@groxxda Awesome observation, I was tackling with this problem for some time and `/proc/mounts` indeed sounds as the possible cause. I'll look into that.
