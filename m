From: "jagajaga" <jagajaga@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Pulseaudio works incorrectly
Date: Tue, 25 Oct 2016 11:41:04 +0000
Message-ID: <19695.c256011733@nixpkgs.nixlore.dev>
In-Reply-To: <19695@nixpkgs.nixlore.dev>
References: <19695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19695#issuecomment-256011733
X-GitHub-Login: jagajaga
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Mic92 

```
connect(9, {sa_family=AF_UNIX, sun_path="/run/user/1000/pulse/native"}, 110) = 0
```

I have such line but application still using alsa.
