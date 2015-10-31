From: "mkrahal" <mkrahal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: youtube-dl missing ffprobe and/or avprobe
Date: Sat, 31 Oct 2015 23:05:27 +0000
Message-ID: <5236.c152779825@nixpkgs.nixlore.dev>
In-Reply-To: <5236@nixpkgs.nixlore.dev>
References: <5236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5236#issuecomment-152779825
X-GitHub-Login: mkrahal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Great, get your emotions straight i think that's the priority here... 

We are here to share constructive tips to solve problems that users are facing. 
I for my part am offering a solution. Now regardless of how primitive the method may seem it still gets the job done. In this case "nix-env" is useless and should not even be considered a source of debate.

As i said (@vcunat please note that "nix-env" is not ever mentioned):

Quick Fix for all windows users:

1.Download the ffmpeg package from http://ffmpeg.zeranoe.com/builds/, unzip it, copy ALL the contents of the Bin directory to the directory where youtube-dl.exe is located.

2.Using DOS navigate to the directory where youtube-dl is located and run using the command:
youtube-dl --extract-audio --audio-format mp3

And voila.... works like a charm.
