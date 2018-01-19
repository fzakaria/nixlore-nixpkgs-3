From: "coretemp" <coretemp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: su does not retain `XDG_RUNTIME_DIR`
Date: Fri, 19 Jan 2018 17:11:29 +0000
Message-ID: <34042.c359030167@nixpkgs.nixlore.dev>
In-Reply-To: <34042@nixpkgs.nixlore.dev>
References: <34042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34042#issuecomment-359030167
X-GitHub-Login: coretemp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is also not the output I was looking for:
```
machinectl shell --uid=1000
systemsettings5 
QXcbConnection: Could not connect to display 
Aborted
```
