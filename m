From: "jerith666" <jerith666@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: KDE task switchers broken
Date: Mon, 01 Aug 2016 20:07:57 +0000
Message-ID: <17432.c236692043@nixpkgs.nixlore.dev>
In-Reply-To: <17432@nixpkgs.nixlore.dev>
References: <17432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17432#issuecomment-236692043
X-GitHub-Login: jerith666
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

At 125ffff, by contrast, I see this on the `systemsettings5` stdout when invoking the "grid" preview:

```
file:///run/current-system/sw/share/kwin/tabbox/present_windows/contents/ui/main.qml:91: TypeError: Cannot read property 'margins' of null
file:///run/current-system/sw/share/kwin/tabbox/present_windows/contents/ui/main.qml:79: TypeError: Cannot read property 'standardMargin' of null
file:///run/current-system/sw/share/kwin/tabbox/present_windows/contents/ui/main.qml:91: TypeError: Cannot read property 'margins' of null
file:///run/current-system/sw/share/kwin/tabbox/present_windows/contents/ui/main.qml:79: TypeError: Cannot read property 'standardMargin' of null
file:///run/current-system/sw/share/kwin/tabbox/present_windows/contents/ui/main.qml:91: TypeError: Cannot read property 'margins' of null
file:///run/current-system/sw/share/kwin/tabbox/present_windows/contents/ui/main.qml:79: TypeError: Cannot read property 'standardMargin' of null
file:///run/current-system/sw/share/kwin/tabbox/present_windows/contents/ui/main.qml:91: TypeError: Cannot read property 'margins' of null
file:///run/current-system/sw/share/kwin/tabbox/present_windows/contents/ui/main.qml:79: TypeError: Cannot read property 'standardMargin' of null
file:///run/current-system/sw/share/kwin/tabbox/present_windows/contents/ui/main.qml:95: TypeError: Cannot read property 'margins' of null
file:///run/current-system/sw/share/kwin/tabbox/present_windows/contents/ui/main.qml:91: TypeError: Cannot read property 'margins' of null
file:///run/current-system/sw/share/kwin/tabbox/present_windows/contents/ui/main.qml:76: TypeError: Cannot read property 'margins' of null
file:///run/current-system/sw/share/kwin/tabbox/present_windows/contents/ui/main.qml:77: TypeError: Cannot read property 'margins' of null
file:///run/current-system/sw/share/kwin/tabbox/present_windows/contents/ui/main.qml:78: TypeError: Cannot read property 'margins' of null
file:///run/current-system/sw/share/kwin/tabbox/present_windows/contents/ui/main.qml:95: TypeError: Cannot read property 'margins' of null
file:///run/current-system/sw/share/kwin/tabbox/present_windows/contents/ui/main.qml:91: TypeError: Cannot read property 'margins' of null
file:///run/current-system/sw/share/kwin/tabbox/present_windows/contents/ui/main.qml:76: TypeError: Cannot read property 'margins' of null 
file:///run/current-system/sw/share/kwin/tabbox/present_windows/contents/ui/main.qml:77: TypeError: Cannot read property 'margins' of null 
file:///run/current-system/sw/share/kwin/tabbox/present_windows/contents/ui/main.qml:78: TypeError: Cannot read property 'margins' of null        
file:///run/current-system/sw/share/kwin/tabbox/present_windows/contents/ui/main.qml:95: TypeError: Cannot read property 'margins' of null        
file:///run/current-system/sw/share/kwin/tabbox/present_windows/contents/ui/main.qml:91: TypeError: Cannot read property 'margins' of null               
file:///run/current-system/sw/share/kwin/tabbox/present_windows/contents/ui/main.qml:76: TypeError: Cannot read property 'margins' of null               
file:///run/current-system/sw/share/kwin/tabbox/present_windows/contents/ui/main.qml:77: TypeError: Cannot read property 'margins' of null                    
file:///run/current-system/sw/share/kwin/tabbox/present_windows/contents/ui/main.qml:78: TypeError: Cannot read property 'margins' of null
file:///run/current-system/sw/share/kwin/tabbox/present_windows/contents/ui/main.qml:95: TypeError: Cannot read property 'margins' of null
file:///run/current-system/sw/share/kwin/tabbox/present_windows/contents/ui/main.qml:91: TypeError: Cannot read property 'margins' of null
file:///run/current-system/sw/share/kwin/tabbox/present_windows/contents/ui/main.qml:76: TypeError: Cannot read property 'margins' of null
file:///run/current-system/sw/share/kwin/tabbox/present_windows/contents/ui/main.qml:77: TypeError: Cannot read property 'margins' of null
file:///run/current-system/sw/share/kwin/tabbox/present_windows/contents/ui/main.qml:78: TypeError: Cannot read property 'margins' of null
file:///run/current-system/sw/share/kwin/tabbox/present_windows/contents/ui/main.qml:28: TypeError: Cannot read property of null
```

... but it works.  :)
