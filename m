From: "larkery" <larkery@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: SDDM Autologin issues after update
Date: Wed, 23 Jan 2019 14:53:30 +0000
Message-ID: <46912.c456830678@nixpkgs.nixlore.dev>
In-Reply-To: <46912@nixpkgs.nixlore.dev>
References: <46912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/46912#issuecomment-456830678
X-GitHub-Login: larkery
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Furthermore, switching to 

```
      displayManager.slim = {
         enable = true;
         autoLogin = true;
         defaultUser = "hinton";
      };
```

Has made it work for me, so I'm alright now.
