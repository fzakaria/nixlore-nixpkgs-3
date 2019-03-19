From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gtk-wave-cleaner: init at 0.22-01
Date: Tue, 19 Mar 2019 22:55:35 +0000
Message-ID: <57870.c474615906@nixpkgs.nixlore.dev>
In-Reply-To: <57870@nixpkgs.nixlore.dev>
References: <57870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57870#issuecomment-474615906
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm I couldn't test this with audio produced with any version of ffmpeg in nixpkgs
```
 ffmpeg -f lavfi -i "sine=frequency=1000:duration=5" -ac 2 output.wav
```

https://github.com/AlisterH/gwc/issues/5

Guess it could be still useful.
