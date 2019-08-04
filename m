From: "ysndr" <ysndr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] typora: 0.9.72 -> 0.9.73
Date: Sun, 04 Aug 2019 11:05:48 +0000
Message-ID: <65915.c517994053@nixpkgs.nixlore.dev>
In-Reply-To: <65915@nixpkgs.nixlore.dev>
References: <65915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65915#issuecomment-517994053
X-GitHub-Login: ysndr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Would not open files if not given as command line argument. This has been an issue before so this might not be a consequence of this update, sadly updating to the newer electron didn't help here.

Also the program shows errors regarding mismatching node versions hindering it from auto reloading files.

![image](https://user-images.githubusercontent.com/7040031/62422805-89951f80-b6b8-11e9-80f0-8713d607155c.png)
