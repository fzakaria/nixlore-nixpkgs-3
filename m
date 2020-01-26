From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bibclean: init at 3.03
Date: Sun, 26 Jan 2020 11:38:08 +0000
Message-ID: <78506.r348373689@nixpkgs.nixlore.dev>
In-Reply-To: <78506@nixpkgs.nixlore.dev>
References: <78506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78506#pullrequestreview-348373689
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Source doesn't seem to be available atm:

```
bibclean> trying http://ftp.math.utah.edu/pub/bibclean/bibclean-3.03.tar.xz
bibclean> % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
bibclean> Dload  Upload   Total   Spent    Left  Speed
bibclean> 0     0    0     0    0     0      0      0 --:--:--  0:00:31 --:--:--     0
bibclean> curl: (28) Failed to connect to ftp.math.utah.edu port 80: Connection timed out
bibclean> Warning: Transient problem: timeout Will retry in 1 seconds. 3 retries left.
bibclean> 0     0    0     0    0     0      0      0 --:--:--  0:00:31 --:--:--     0
bibclean> curl: (28) Failed to connect to ftp.math.utah.edu port 80: Connection timed out
bibclean> Warning: Transient problem: timeout Will retry in 2 seconds. 2 retries left.
bibclean> 0     0    0     0    0     0      0      0 --:--:--  0:00:31 --:--:--     0
bibclean> curl: (28) Failed to connect to ftp.math.utah.edu port 80: Connection timed out
bibclean> Warning: Transient problem: timeout Will retry in 4 seconds. 1 retries left.
bibclean> 0     0    0     0    0     0      0      0 --:--:--  0:00:31 --:--:--     0
bibclean> curl: (28) Failed to connect to ftp.math.utah.edu port 80: Connection timed out
bibclean> error: cannot download bibclean-3.03.tar.xz from any mirror
```
