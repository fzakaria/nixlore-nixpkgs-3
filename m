From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [17.03] DBus activation fails for user installed packages
Date: Sun, 12 Mar 2017 19:44:45 +0000
Message-ID: <23770.c285970116@nixpkgs.nixlore.dev>
In-Reply-To: <23770@nixpkgs.nixlore.dev>
References: <23770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23770#issuecomment-285970116
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you @abbradar. You really improved the dbus stuff and I understand the thinking behind removing standard_session_servicedirs. But yeah, unfortunately it also affected the user installed services.
