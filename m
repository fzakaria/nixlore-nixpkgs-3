From: "sjau" <sjau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add Apache Guacamole
Date: Thu, 17 Aug 2023 15:11:59 +0000
Message-ID: <17879.c1682459729@nixpkgs.nixlore.dev>
In-Reply-To: <17879@nixpkgs.nixlore.dev>
References: <17879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17879#issuecomment-1682459729
X-GitHub-Login: sjau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Figured now out to use it with NLA also:
```
        <connection name="Win NLA">
            <protocol>rdp</protocol>
            <param name="hostname">10.10.10.201</param>
            <param name="port">3389</param>
            <param name="username">Win User</param>
            <param name="password">Win Password</param>
            <param name="security">nla</param>
            <param name="ignore-cert">true</param>
        </connection>
```
