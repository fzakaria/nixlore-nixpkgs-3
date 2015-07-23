From: "CestDiego" <CestDiego@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mopidy Can't find local directories "Local Media Dir does not exist"
Date: Thu, 23 Jul 2015 12:06:01 +0000
Message-ID: <8959.c124076821@nixpkgs.nixlore.dev>
In-Reply-To: <8959@nixpkgs.nixlore.dev>
References: <8959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8959#issuecomment-124076821
X-GitHub-Login: CestDiego
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

it runs as mopidy user in the `audio` group. I changed permissions on the folder. and still nothing...Weird thing is that it says it doesn't exist, not that it doesn't have permissions to access it

```
~/Music|⇒ l                                                               
total 12K
drwxr-xr-x  3 jarvis users 4.0K Jul 22 16:10 .
drwx------ 31 jarvis users 4.0K Jul 23 02:15 ..
drwxrwxr-x  2 jarvis audio 4.0K Jul 22 16:17 mopidy
```

I had it set before to `mopidy:mopidy` and no luck so I tried not with the audio group. GIven that both my user and mopidy's are on it
