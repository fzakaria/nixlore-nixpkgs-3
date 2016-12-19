From: "surajssd" <surajssd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: youtube-dl missing ffprobe and/or avprobe
Date: Mon, 19 Dec 2016 06:57:56 +0000
Message-ID: <5236.c267894917@nixpkgs.nixlore.dev>
In-Reply-To: <5236@nixpkgs.nixlore.dev>
References: <5236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5236#issuecomment-267894917
X-GitHub-Login: surajssd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this was solved on `fedora` using 

```bash
sudo dnf -y install ffmpeg
```
