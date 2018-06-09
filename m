From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Move from GitHub long-term
Date: Sat, 09 Jun 2018 05:53:15 +0000
Message-ID: <41448.c395942619@nixpkgs.nixlore.dev>
In-Reply-To: <41448@nixpkgs.nixlore.dev>
References: <41448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41448#issuecomment-395942619
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(Let's please keep PulseAudio out of the discussion, it's completely
unrelated to it)

@oxij https://developer.github.com/changes/2018-05-24-user-migration-api/

I don't think it's accessible from outside the NixOS organization, but
anyway I do think it would be best that someone from the NixOS team runs
it in a cronjob for backup, and why not put it somewhere on nixos.org
for download for people who'd want to script stuff on it.

It's not RFC5322, it's still something that should be script-able: JSON.
(And pre-emptive opinion: I think a JSON vs. email debate is just as
irrelevant to this thread as is the PulseAudio vs libcardiacarrest
debate :p)
