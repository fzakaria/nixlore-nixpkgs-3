From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: DynamicUser is broken
Date: Tue, 13 Nov 2018 10:57:05 +0000
Message-ID: <50273.c438224189@nixpkgs.nixlore.dev>
In-Reply-To: <50273@nixpkgs.nixlore.dev>
References: <50273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/50273#issuecomment-438224189
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah I also get this in the logs:

```
‣ Type=error  Endian=l  Flags=1  Version=1  Priority=0 Cookie=2232  ReplyCookie=2
  Sender=:1.0  Destination=:1.167
  ErrorName=org.freedesktop.systemd1.NoSuchDynamicUser  ErrorMessage="Dynamic user iamatest does not exist."
  UniqueName=:1.0
  MESSAGE "s" {
          STRING "Dynamic user iamatest does not exist.";
  };
‣ Type=error  Endian=l  Flags=1  Version=1  Priority=0 Cookie=2233  ReplyCookie=2
  Sender=:1.0  Destination=:1.168
  ErrorName=org.freedesktop.systemd1.NoSuchDynamicUser  ErrorMessage="Dynamic user ID 63915 does not exist."
  UniqueName=:1.0
  MESSAGE "s" {
          STRING "Dynamic user ID 63915 does not exist.";
};
```

Here is the full trace:
https://gist.github.com/arianvp/afa176048d1ad5ffd0698ddd5af729d2
