From: "dustinlacewell" <dustinlacewell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [WIP]: NixOS: (Jack / Pro) Audio Infrastructure
Date: Sun, 24 Jan 2021 21:31:28 +0000
Message-ID: <71283.c766435762@nixpkgs.nixlore.dev>
In-Reply-To: <71283@nixpkgs.nixlore.dev>
References: <71283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71283#issuecomment-766435762
X-GitHub-Login: dustinlacewell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am not able to connect to a bluetooth speaker that I am paired with and trusted:

```
[bluetooth]# connect 08:EB:ED:0B:A2:11
Attempting to connect to 08:EB:ED:0B:A2:11
Failed to connect: org.bluez.Error.Failed
```

Blueman says "Protocol not available"

Journalctl for bluetooth service says:

```
a2dp-sink profile connect failed for 08:EB:ED:0B:A2:11: Protocol not available
```
