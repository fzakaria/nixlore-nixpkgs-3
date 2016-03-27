From: "Gomez" <Gomez@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Setting networking.firewall.checkReversePath prevents DHCP server to work
Date: Sun, 27 Mar 2016 14:01:25 +0000
Message-ID: <10101.c202069038@nixpkgs.nixlore.dev>
In-Reply-To: <10101@nixpkgs.nixlore.dev>
References: <10101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10101#issuecomment-202069038
X-GitHub-Login: Gomez
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hit this too on a kvm setup :( Buried many hours... 

```
networking.firewall.checkReversePath = false
```

works as a workaround.
