From: "michalrus" <michalrus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemctl --user is broken
Date: Thu, 27 Oct 2016 13:34:27 +0000
Message-ID: <15653.c256641983@nixpkgs.nixlore.dev>
In-Reply-To: <15653@nixpkgs.nixlore.dev>
References: <15653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15653#issuecomment-256641983
X-GitHub-Login: michalrus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey, I’ve got some new insight (perhaps).

Everytime when this happens (still does sometimes), running just `systemctl` highlights:

```
● user@31337.service                                      loaded failed     failed
        User Manager for UID 31337
```

All other services are running correctly.
