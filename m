From: "Mathnerd314" <Mathnerd314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] DESCRIPTION CHANGE ONLY- NO CHECKS NEEDED.
Date: Sun, 12 May 2019 14:29:37 +0000
Message-ID: <60610.c491600696@nixpkgs.nixlore.dev>
In-Reply-To: <60610@nixpkgs.nixlore.dev>
References: <60610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60610#issuecomment-491600696
X-GitHub-Login: Mathnerd314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Descriptions from other distros:
* Gentoo: Hanazono font is a Japanese mincho font based on GlyphWiki
* Fedora:
  * Japanese Mincho-typeface TrueType font
  * Hanazono Mincho typeface is a Japanese TrueType font that developed with a support of Grant-in-Aid for Publication of Scientific Research Results from Japan Society for the Promotion of Science and the International Research Institute for Zen Buddhism (IRIZ), Hanazono University. also with volunteers who work together on glyphwiki.org. This font contains 107518 characters in ISO/IEC 10646 and Unicode Standard, also supports character sets: - 6355 characters in JIS X 0208:1997 - 5801 characters in JIS X 0212:1990 - 3695 characters in JIS X 0213:2004 - 6763 characters in GB 2312-80 - 13053 characters in Big-5 - 4888 characters in KS X 1001:1992 - 360 characters in IBM extensions - 9810 characters in IICORE - Kanji characters in GB18030-2000 - Kanji characters in Adobe-Japan1-6
* Debian:
  * Japanese TrueType mincho font by KAGE system and FontForge
  * This font is Japanese KANJI free font. The KAGE system and FontForge are used for the generation of this font. Collected glyph uses all the data registered in glyphwiki. 
* FreeBSD:
  * CJK Mincho-typeface developed by Hanazono University
  * Hanazono Mincho typeface is a CJK TrueType font that developed with a
support of Grant-in-Aid for Publication of Scientific Research Results
from Japan Society for the Promotion of Science and the International
Research Institute for Zen Buddhism (IRIZ), Hanazono University. also
with volunteers who work together on glyphwiki.org.
* Arch: A free Japanese kanji font, which contains about 78,685 characters (and 2 SPACEs) defined in ISO/IEC 10646 standard / the Unicode standard.

I don't think it's correct to call a university-led collection of volunteers (GlyphWiki) a "Japanese foundry". But it does seem that 'kanji' is not correct as the font contains non-kanji characters, so 'CJK font' is more accurate. Overall I'd say it's an improvement but I think the description could still be improved further.
