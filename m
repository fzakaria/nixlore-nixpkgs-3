From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [17.03] DBus activation fails for user installed packages
Date: Sun, 12 Mar 2017 19:17:15 +0000
Message-ID: <23770.c285967582@nixpkgs.nixlore.dev>
In-Reply-To: <23770@nixpkgs.nixlore.dev>
References: <23770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23770#issuecomment-285967582
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sigh, DBus is tricky. I didn't know that `standard_session_servicedirs` includes XDG directories and removed it to increase purity. Sorry for that, fixed it and leaved a comment for others.
