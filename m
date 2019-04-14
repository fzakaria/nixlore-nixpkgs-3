From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] guitarix: 0.37.3 ->0.38.1
Date: Sun, 14 Apr 2019 00:00:34 +0000
Message-ID: <59420.c482901459@nixpkgs.nixlore.dev>
In-Reply-To: <59420@nixpkgs.nixlore.dev>
References: <59420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59420#issuecomment-482901459
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

guitarix2 (0.38.0) unstable; urgency=low

  * fix bug 67, dont use malloc.h on FreeBSD
  * remove assert for ports count, to allow save removing of changed LV2 plugins
  * add new option -E --hideonquit, this makes the UI experience smooth when used as LV2 plugin
  * add support for LV2_URID_Map, LV2_URID_Unmap and LV2_OPTIONS to allow more plugs to load
  * fix compiler warnings with gcc 8
  * add exit handler and warning when samplerate is above 96kHz
  * hide splash on error message
  * set online help to sourcforge/discussion
  * add Russian-language translation by Valeriy Shtobbe and Olesya Gerasimenko, many thanks!
  * update all build scripts to use faust version 2.15.11 and update all generated faust files

0.38.1 fixes build with musl

@GrahamcOfBorg build guitarix
