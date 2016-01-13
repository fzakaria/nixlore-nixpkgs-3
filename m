From: "2chilled" <2chilled@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Teamviewer package is broken
Date: Wed, 13 Jan 2016 19:04:57 +0000
Message-ID: <12362.c171399579@nixpkgs.nixlore.dev>
In-Reply-To: <12362@nixpkgs.nixlore.dev>
References: <12362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12362#issuecomment-171399579
X-GitHub-Login: 2chilled
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@abbradar note that TeamViewer 11 (nixpkgs-unstable) also seems to have a problem:

```
sudo teamviewer --daemon start

systemctl start teamviewerd.service
Failed to start teamviewerd.service: Unit teamviewerd.service failed to load: No such file or directory.
fail
```
