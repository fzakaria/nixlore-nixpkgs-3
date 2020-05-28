From: "wnklmnn" <wnklmnn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Please, fix a patch in KeePass-2.45 so the package would able to build
Date: Thu, 28 May 2020 11:01:09 +0000
Message-ID: <88999.c635271184@nixpkgs.nixlore.dev>
In-Reply-To: <88999@nixpkgs.nixlore.dev>
References: <88999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/88999#issuecomment-635271184
X-GitHub-Login: wnklmnn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, 
I added to commits to my [keepass](https://github.com/wnklmnn/nixpkgs/tree/keepass) branch. 
One to add the missing string replacement variable which I missed to see in my update. 
The second commit would update keeagent to version 0.12.0 since version 0.10.1 is not comaptible with keepass 2.41+.
