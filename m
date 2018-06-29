From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/4]_libical:_2.0.0_=E2=86=92_3.0.3?=
Date: Fri, 29 Jun 2018 12:27:13 +0000
Message-ID: <42762.c401339156@nixpkgs.nixlore.dev>
In-Reply-To: <42762@nixpkgs.nixlore.dev>
References: <42762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42762#issuecomment-401339156
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Dependent packages:

- [x] kdeApplications.kcalcore
- [ ] gnokii :warning: broken 
- [x] obexd
- [x] xfce.orage
- [x] xfce4-13.orage
- [x] bluez
- [x] osmo
- [ ] kmymoney :warning: unrelated 
    ```
    /build/kmymoney-5.0.1/kmymoney/plugins/kbanking/widgets/chiptandialog.cpp: In member function 'void chipTanDialog::setTanLimits(const int&, const int&)':
    /build/kmymoney-5.0.1/kmymoney/plugins/kbanking/widgets/chiptandialog.cpp:116:34: error: expected type-specifier before 'QRegExpValidator'
       ui->tanInput->setValidator(new QRegExpValidator(QRegExp(QString("\\d{%1,%2}").arg(minLength).arg(maxLength)), ui->tanInput));
                                      ^~~~~~~~~~~~~~~~
    /build/kmymoney-5.0.1/kmymoney/plugins/kbanking/widgets/chiptandialog.cpp:114:45: warning: unused parameter 'minLength' [-Wunused-parameter]
     void chipTanDialog::setTanLimits(const int& minLength, const int& maxLength)
                                                 ^~~~~~~~~
    /build/kmymoney-5.0.1/kmymoney/plugins/kbanking/widgets/chiptandialog.cpp:114:67: warning: unused parameter 'maxLength' [-Wunused-parameter]
     void chipTanDialog::setTanLimits(const int& minLength, const int& maxLength)
                                                                       ^~~~~~~~~
    ```
- [x] gnome3.california
- [x] gnome3.gnome-shell
- [x] gnome3.evolution-data-server
- [x] gnome3.evolution
