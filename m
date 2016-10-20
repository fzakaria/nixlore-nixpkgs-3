From: "ericsagnes" <ericsagnes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Pulseaudio works incorrectly
Date: Thu, 20 Oct 2016 06:17:48 +0000
Message-ID: <19695.c255018730@nixpkgs.nixlore.dev>
In-Reply-To: <19695@nixpkgs.nixlore.dev>
References: <19695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19695#issuecomment-255018730
X-GitHub-Login: ericsagnes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Have you tried to clean the pulseaudio related files in `/tmp`? 

I had a problem with pulseaudio not working after a recent update, cleaning `/tmp` by setting `boot.clearTmpDir = true` and rebooting solved the problem.
