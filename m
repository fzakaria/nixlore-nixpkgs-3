From: "omasanori" <omasanori@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vulnerability roundup 77: qt-4.8.7: 9 advisories
Date: Sat, 06 Mar 2021 20:12:34 +0000
Message-ID: <73679.c792044698@nixpkgs.nixlore.dev>
In-Reply-To: <73679@nixpkgs.nixlore.dev>
References: <73679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73679#issuecomment-792044698
X-GitHub-Login: omasanori
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- CVE-2014-0190: Fixed upstream at [f1b76c126c476c155af8c404b97c42cd1a709333](https://codereview.qt-project.org/gitweb?p=qt/qt.git;a=commit;h=f1b76c126c476c155af8c404b97c42cd1a709333), released as 4.8.7. Seems false positive. See https://codereview.qt-project.org/c/qt/qt/+/84035 for details.
- CVE-2015-0295: Fixed upstream at [e50aa2252cdd5cb53eef7d8c4503c7edff634f68](https://codereview.qt-project.org/gitweb?p=qt/qt.git;a=commit;h=e50aa2252cdd5cb53eef7d8c4503c7edff634f68), released ad 4.8.7. Seems false positive. See https://codereview.qt-project.org/c/qt/qt/+/107108 for details.
- CVE-2017-10904: This CVE targets Qt for Android. Not applicable.
- CVE-2017-10905: This CVE targets Qt for Android. Not applicable.
