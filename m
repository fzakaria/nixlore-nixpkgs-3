From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mono: init at 4.8
Date: Tue, 07 Nov 2017 13:52:29 +0000
Message-ID: <31310.c342488190@nixpkgs.nixlore.dev>
In-Reply-To: <31310@nixpkgs.nixlore.dev>
References: <31310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31310#issuecomment-342488190
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While testing all the binaries, I noticed:

```console
$ ./soapsuds
Unhandled Exception:
System.Runtime.Serialization.SerializationException: Unable to find assembly 'soapsuds, Version=0.0.0.0, Culture=neutral, PublicKeyToken=null'.
```

is that to be expected?
