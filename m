From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Set man page path correctly
Date: Wed, 17 Oct 2018 14:42:02 +0000
Message-ID: <23601.c430656466@nixpkgs.nixlore.dev>
In-Reply-To: <23601@nixpkgs.nixlore.dev>
References: <23601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23601#issuecomment-430656466
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(triage) IIUC the next step is to remove MANPATH from NixOS profiles, so that bugs surface correctly all the time and not only rarely, and so that they can be actually fixed. Is that correct?
