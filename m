From: "heydojo" <heydojo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chromium: 47.0.2526.106 - > 48.0.2564.97 (security fixes)
Date: Sun, 31 Jan 2016 10:45:51 +0000
Message-ID: <12692.c177463429@nixpkgs.nixlore.dev>
In-Reply-To: <12692@nixpkgs.nixlore.dev>
References: <12692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12692#issuecomment-177463429
X-GitHub-Login: heydojo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat the problem is at google's end. The 32 bit version of the dev channel just 404s.
I am going to solve this by making the dev and beta channels the same and they can be bumped again in the future and hopefully google will have sorted their servers out.

What do you think?
