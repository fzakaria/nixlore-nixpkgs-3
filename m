From: "jbboehr" <jbboehr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] php: fix compilation when ldap header exists on host system
Date: Sat, 04 Nov 2017 01:12:48 +0000
Message-ID: <31216.c341861158@nixpkgs.nixlore.dev>
In-Reply-To: <31216@nixpkgs.nixlore.dev>
References: <31216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31216#issuecomment-341861158
X-GitHub-Login: jbboehr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now it looks like the build is timing out...

`The log length has exceeded the limit of 4 MB (this usually means that the test suite is raising the same exception over and over). The job has been terminated`
