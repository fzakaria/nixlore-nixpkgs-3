From: "mguentner" <mguentner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hostapd/wpa_supplicant: update urls
Date: Sun, 17 Sep 2017 11:36:48 +0000
Message-ID: <29467.c330037858@nixpkgs.nixlore.dev>
In-Reply-To: <29467@nixpkgs.nixlore.dev>
References: <29467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29467#issuecomment-330037858
X-GitHub-Login: mguentner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I only see a HTTP 200 OK, however the files are also available through https.
```
% Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0*   Trying 212.71.239.96...
* TCP_NODELAY set
* Connected to w1.fi (212.71.239.96) port 80 (#0)
> GET /releases/wpa_supplicant-2.6.tar.gz HTTP/1.1
> Host: w1.fi
> User-Agent: curl/7.55.1
> Accept: */*
>
< HTTP/1.1 200 OK
< Date: Sun, 17 Sep 2017 11:35:13 GMT
< Server: Apache/2.2.22 (Ubuntu)
< Last-Modified: Sun, 02 Oct 2016 19:29:18 GMT
< ETag: "1d3d98-2a03f4-53de6d7ed9f80"
< Accept-Ranges: bytes
< Content-Length: 2753524
< Content-Type: application/x-gzip
<
{ [1116 bytes data]
100 2688k  100 2688k    0     0  1344k      0  0:00:02  0:00:02 --:--:-- 1183k
* Connection #0 to host w1.fi left intact
```
