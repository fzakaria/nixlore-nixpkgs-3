From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] steam: provide pidof and lsusb for Steam VR
Date: Sun, 03 Feb 2019 20:06:21 +0000
Message-ID: <55136.c460083593@nixpkgs.nixlore.dev>
In-Reply-To: <55136@nixpkgs.nixlore.dev>
References: <55136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55136#issuecomment-460083593
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without this, Steam VR would fail to start with an 'HMD not found' message box.  The output contained lots of errors about missing `lsusb` and `pidof`.  I was also getting the error described in #40209, but I'm not sure if this is a complete fix for that issue.
