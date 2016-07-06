From: "RamKromberg" <RamKromberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] librsvg: 2.40.9 -> 2.40.16 (WIP)
Date: Wed, 06 Jul 2016 17:39:13 +0000
Message-ID: <16735.c230848085@nixpkgs.nixlore.dev>
In-Reply-To: <16735@nixpkgs.nixlore.dev>
References: <16735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16735#issuecomment-230848085
X-GitHub-Login: RamKromberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> would it be better to provide this as a new package?

@vrthra I think it's unavoidable if kde4 is to be kept. It's why ffmpeg_2 is kept around after all. 

Though, like ffmpeg_2, the new version should take the default librsvg namespace. Of course, that would mean trial and error of over 50 packages with the new version... I guess poor travis is going to earn it's keep :D
