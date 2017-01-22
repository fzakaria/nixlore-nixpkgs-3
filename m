From: "jpierre03" <jpierre03@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Create a "high security" profile
Date: Sun, 22 Jan 2017 14:50:45 +0000
Message-ID: <20161.c274335279@nixpkgs.nixlore.dev>
In-Reply-To: <20161@nixpkgs.nixlore.dev>
References: <20161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20161#issuecomment-274335279
X-GitHub-Login: jpierre03
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@siddharthist some services default configuration requires user inputs.

Typically, fail2ban is used to block and informs. An email notification is common configration.

To me: a default "secure" profile should install **and** configure with strong default settings.

@spacekitteh what about :
- DNS resolver with DNSSEC enabled
- strong SSH server configuration (https://wiki.mozilla.org/Security/Guidelines/OpenSSH#Modern_.28OpenSSH_6.7.2B.29)
