From: "allgreed" <allgreed@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: workrave: cannot change settings
Date: Thu, 26 Dec 2019 23:30:42 +0000
Message-ID: <56077.c569149722@nixpkgs.nixlore.dev>
In-Reply-To: <56077@nixpkgs.nixlore.dev>
References: <56077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56077#issuecomment-569149722
X-GitHub-Login: allgreed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've just stumbled upon this problem, following warning might be related as it was printed whenever I've changed the setttings:
```
(workrave:16062): dconf-WARNING **: 00:24:34.745: failed to commit changes to dconf: GDBus.Error:org.freedesktop.DBus.Error.ServiceUnknown: The name ca.desrt.dconf was not provided by any .service files
```
@tbenst did you see the warning as well?
