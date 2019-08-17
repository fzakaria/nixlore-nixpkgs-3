From: "fadenb" <fadenb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] graylog: 3.0.2 -> 3.1.0
Date: Sat, 17 Aug 2019 12:48:43 +0000
Message-ID: <66754.c522233780@nixpkgs.nixlore.dev>
In-Reply-To: <66754@nixpkgs.nixlore.dev>
References: <66754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66754#issuecomment-522233780
X-GitHub-Login: fadenb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ma27 the test run by grahamcofborg timed out:
```
machine# [  430.822295] systemd[1]: graylog.service: Start-pre operation timed out. Terminating.
machine# [  430.893546] systemd[1]: graylog.service: Control process exited, code=killed, status=15/TERM
machine# [  430.947447] systemd[1]: graylog.service: Failed with result 'timeout'.
machine# [  431.041879] systemd[1]: Failed to start Graylog Server.
```
locally it seems to succeed
