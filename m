From: "Zimmi48" <Zimmi48@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: timesyncd times out while waiting from server response
Date: Fri, 10 Mar 2017 16:29:52 +0000
Message-ID: <23708.c285715590@nixpkgs.nixlore.dev>
In-Reply-To: <23708@nixpkgs.nixlore.dev>
References: <23708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23708#issuecomment-285715590
X-GitHub-Login: Zimmi48
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Indeed, I can

```
Starting Nmap 7.40 ( https://nmap.org ) at 2017-03-10 17:21 CET
Nmap scan report for 0.nixos.pool.ntp.org (195.154.174.209)
Host is up (0.0016s latency).
Other addresses for 0.nixos.pool.ntp.org (not scanned): 80.74.64.2 212.83.158.83 91.121.167.54
rDNS record for 195.154.174.209: leeto.nicolbolas.org
PORT    STATE         SERVICE
123/udp open|filtered ntp

Nmap done: 1 IP address (1 host up) scanned in 20.73 seconds
```

And thanks for the advice of using `date` to set the date ;)
