From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] kbfs service: init
Date: Tue, 09 May 2017 09:35:53 +0000
Message-ID: <25610.c300112935@nixpkgs.nixlore.dev>
In-Reply-To: <25610@nixpkgs.nixlore.dev>
References: <25610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25610#issuecomment-300112935
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Have you actually tried this? I was trying some time ago to get this running (you also need a ```keybase service``` service by the way) but I was unable to launch kbfs in a systemd user service due to mounts not working: 
```
May 09 17:31:56 mildred kbfsfuse[13251]: 2017/05/09 17:31:56 mount helper error: fusermount: mount failed: Operation not permitted
```
