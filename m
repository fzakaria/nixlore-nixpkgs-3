From: "azazel75" <azazel75@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: slimserver: indexing doesn't work
Date: Fri, 18 May 2018 21:49:06 +0000
Message-ID: <40589.c390341792@nixpkgs.nixlore.dev>
In-Reply-To: <40589@nixpkgs.nixlore.dev>
References: <40589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40589#issuecomment-390341792
X-GitHub-Login: azazel75
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


Hi Philipp, thanks for looking into this...
>>>>> "Philipp" == Philipp Hausmann <notifications@github.com> writes:

    Philipp> What are your exact settings?

I've tried to attach the server.prefs to this message, we'll see if it
ends up correctly in the issue, there's nothing private.

    Philipp> Do you have the Pictures/Videos checkbox
    Philipp> set for your media folder?

no, just music

    Philipp> What kind of file provokes the issue (mp3, flac, ogg, png,
    Philipp> jpg, mkv)?

It's not clear from the logs, but the only filetypes I use are flac,
mp3, jpg and png for the covers, m3u for the playlists.

I do have a couple of additional indexes by composer and by conductor to
help with classical music.

    Philipp> Does the media database contain no entries at all after the
    Philipp> scan has aborted or does the scan partially succeed?

I've still to access the database files, but the effect is strange: the
various list (artists, albums, etc..) are browsable, but the search from
the ui  doesn't work at all, returning always empty results.

Previously I had the slimserver running on Debian, that's why it's so
customized.
