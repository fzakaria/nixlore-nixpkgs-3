From: "boobiesinc" <boobiesinc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: libsodium: download url cannot be resolved (DNS)
Date: Tue, 17 May 2016 10:28:56 +0000
Message-ID: <15515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15515
X-GitHub-Login: boobiesinc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

May I suggest using this url for downloads: https://github.com/jedisct1/libsodium/releases

Because the current one `download.libsodium.org` (even though it's listed in google search as valid), does not currently work anymore:
`Couldn't resolve host`
![resvirtualbox_nixos2_17_05_2016_13_24_23](https://cloud.githubusercontent.com/assets/19384416/15319273/bc4d2dba-1c32-11e6-8bfc-2ee484b9842d.png)
```

; <<>> DiG 9.10.3-P4 <<>> @8.8.8.8 download.libsodium.org
; (1 server found)
;; global options: +cmd
;; Got answer:
;; ->>HEADER<<- opcode: QUERY, status: SERVFAIL, id: 60018
;; flags: qr rd ra; QUERY: 1, ANSWER: 0, AUTHORITY: 0, ADDITIONAL: 1

;; OPT PSEUDOSECTION:
; EDNS: version: 0, flags:; udp: 512
;; QUESTION SECTION:
;download.libsodium.org.        IN  A

;; Query time: 96 msec
;; SERVER: 8.8.8.8#53(8.8.8.8)
;; WHEN: Tue May 17 13:25:34 EEST 2016
;; MSG SIZE  rcvd: 51


; <<>> DiG 9.10.3-P4 <<>> @8.8.8.8 libsodium.org
; (1 server found)
;; global options: +cmd
;; Got answer:
;; ->>HEADER<<- opcode: QUERY, status: SERVFAIL, id: 62607
;; flags: qr rd ra; QUERY: 1, ANSWER: 0, AUTHORITY: 0, ADDITIONAL: 1

;; OPT PSEUDOSECTION:
; EDNS: version: 0, flags:; udp: 512
;; QUESTION SECTION:
;libsodium.org.         IN  A

;; Query time: 90 msec
;; SERVER: 8.8.8.8#53(8.8.8.8)
;; WHEN: Tue May 17 13:25:37 EEST 2016
;; MSG SIZE  rcvd: 42

```
context: https://github.com/NixOS/nixpkgs/issues/14562#issuecomment-219475505

---
GitHub: https://github.com/NixOS/nixpkgs/issues/15515
