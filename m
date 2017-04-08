From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: uptimed: No database
Date: Sat, 08 Apr 2017 11:06:53 +0000
Message-ID: <22437.c292711037@nixpkgs.nixlore.dev>
In-Reply-To: <22437@nixpkgs.nixlore.dev>
References: <22437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22437#issuecomment-292711037
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some logs from the journal:

```
Apr 08 12:56:22 terry uptimed[865]: uptimed: no useable database found.
Apr 08 12:56:22 terry uptimed[865]: uptimed: cannot write to /var/spool/uptimed/records
Apr 08 12:56:22 terry uptimed[865]: uptimed: cannot write to /var/spool/uptimed/records
Apr 08 12:56:22 terry uptimed[865]: uptimed: cannot write to /var/spool/uptimed/records
```

Pinging maintainers of the service (there is no maintainer in the pkg): @shlevy @copumpkin
