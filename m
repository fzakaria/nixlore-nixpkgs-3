From: "brodul" <brodul@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kicad: 4.0.7 -> 5.0.0
Date: Sun, 29 Jul 2018 08:35:23 +0000
Message-ID: <44122.c408661140@nixpkgs.nixlore.dev>
In-Reply-To: <44122@nixpkgs.nixlore.dev>
References: <44122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44122#issuecomment-408661140
X-GitHub-Login: brodul
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now it builds. There is an error when pcbnew is launched.
```
10:32:32 AM: Python error -1 occurred running string `import wxversion;  wxversion.select('3.0')`
10:32:32 AM: pcbnewInitPythonScripting() failed.
```
OpenGL works fine.
